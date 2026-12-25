implementation:
let
  overridable = content: {
    inherit content;
    _type = "override";
    priority = 900;
  };
  derivation = {
    name = "foo";
    type = "derivation";
  };
  forced = {
    _type = "override";
    content = "foo";
    priority = 50;
  };
in
{
  testMkOverridableAgainstNestedValues = {
    expected = {
      a = overridable 1;
      b.c = overridable "foo";
    };
    expr = implementation.mkOverridable {
      a = 1;
      b.c = "foo";
    };
  };
  testMkOverridableAgainstDerivation = {
    expected = {
      a = overridable derivation;
    };
    expr = implementation.mkOverridable { a = derivation; };
  };
  testMkOverridableAgainstMergeableAndPrioritizedValues = {
    expected = {
      a = [ 1 ];
      b = forced;
      c = { };
    };
    expr = implementation.mkOverridable {
      a = [ 1 ];
      b = forced;
      c = { };
    };
  };
}
