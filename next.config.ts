import type { NextConfig } from "next";

const nextConfig: NextConfig = {
  output: "standalone",
  serverExternalPackages: ["js-yaml"],
  experimental: {
    agentUpgrade: "security",
  },
};

export default nextConfig;
