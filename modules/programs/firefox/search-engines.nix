{
  Add = [
    {
      Alias = "@d";
      Name = "duckduckgo";
      URLTemplate = "https://noai.duckduckgo.com/?ia=web&t=h_&q={searchTerms}";
    }
    {
      Alias = "@g";
      Name = "google";
      URLTemplate = "https://www.google.com/search?q={searchTerms}";
    }
    {
      Alias = "@ng";
      Name = "noogle";
      URLTemplate = "https://noogle.dev/q?term={searchTerms}";
    }
    {
      Alias = "@np";
      Name = "nixpkgs";
      URLTemplate = "https://search.nixos.org/packages?query={searchTerms}";
    }
    {
      Alias = "@no";
      Name = "nixopts";
      URLTemplate = "https://search.nixos.org/options?query={searchTerms}";
    }
    {
      Alias = "@wiki";
      Name = "wikipedia";
      URLTemplate = "https://wikipedia.org/wiki/Special:Search?search={searchTerms}";
    }
  ];

  Default = "duckduckgo";
  DefaultPrivate = "duckduckgo";
  PreventInstalls = true;
  Remove = [
    "Bing"
    "Google"
    "Wikipedia (en)"
  ];
}
