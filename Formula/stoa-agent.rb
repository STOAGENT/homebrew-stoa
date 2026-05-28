class StoaAgent < Formula
  desc "STOA Agent — a chamber of six personas + one dispatcher (CLI)"
  homepage "https://stoax.xyz"
  # Stable source: PyPI sdist (more reliable + cacheable than GitHub Release
  # asset; trusted-publisher OIDC chain guarantees authenticity).
  url "https://files.pythonhosted.org/packages/e3/8b/796d5cdaa647e9b34161e0e166c0e35c1de5a620a1d214743fda189283d8/stoa_agent-0.14.5.tar.gz"
  sha256 "c723c79eb271c103864eb07e0e328f4e50f165298888cef767c267b4c5684646"
  license "MIT"

  depends_on "python@3.13"
  depends_on "uv"

  def install
    # Use uv to materialise the venv + install stoa-agent. uv resolves the
    # full dep tree from the sdist's pyproject.toml automatically, which
    # avoids the giant `resource` block list `brew create --python` would
    # otherwise demand (stoa-agent's transitive dep graph is ~230 packages
    # and rapidly rotating — pinning each one in the formula would be a
    # constant update churn).
    ENV["UV_NO_CONFIG"] = "1"
    ENV["VIRTUAL_ENV"] = libexec.to_s
    system Formula["uv"].opt_bin/"uv", "venv",
           "--python", Formula["python@3.13"].opt_bin/"python3.13",
           libexec
    system Formula["uv"].opt_bin/"uv", "pip", "install",
           "--python", libexec/"bin/python", "."

    # Install the bundled skills next to the agent so STOA_BUNDLED_SKILLS
    # resolves cleanly under the formula's pkgshare prefix.
    pkgshare.install "skills" if File.exist?("skills")
    pkgshare.install "optional-skills" if File.exist?("optional-skills")

    # Audit v13 HIGH-1 fix: shim names + env vars match the runtime
    # binaries declared in pyproject.toml ([project.scripts]:
    # stoa / stoa-agent / stoa-acp). The previous formula iterated
    # hermes/hermes-agent/hermes-acp + set HERMES_* env vars which
    # the post-rebrand CLI doesn't read.
    %w[stoa stoa-agent stoa-acp].each do |exe|
      next unless (libexec/"bin"/exe).exist?

      env = {
        STOA_MANAGED: "homebrew",
      }
      env[:STOA_BUNDLED_SKILLS] = (pkgshare/"skills").to_s if (pkgshare/"skills").exist?
      env[:STOA_OPTIONAL_SKILLS] = (pkgshare/"optional-skills").to_s if (pkgshare/"optional-skills").exist?
      (bin/exe).write_env_script(libexec/"bin"/exe, env)
    end
  end

  test do
    # `stoa --version` is the cheapest smoke test that exercises the venv
    # + the entry-point shim + reads stoa_cli.__version__. Anything broken
    # in the install chain shows up here.
    assert_match "STOA Agent v#{version}", shell_output("#{bin}/stoa --version")
  end
end
