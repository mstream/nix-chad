chadLib: rec {
  description = "module system helpers";
  implementation = import ./implementation chadLib;
  tests = import ./tests implementation;
}
