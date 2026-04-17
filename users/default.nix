# User profile — edit the values below to make this config yours.
#
# Find your username:  whoami
# Find your hostname:  scutil --get LocalHostName
{
  primary = {
    username = "your-username";
    fullName = "Your Name";
    email = "you@example.com";
    # SSH signing key for git commits (set to null to disable commit signing).
    # To find yours with 1Password CLI: `op read "op://Private/GitHub SSH Key/public key"`
    gitKey = null;
    homeDirectory = "/Users/your-username";
  };
}
