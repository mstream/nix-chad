chadLib:
let
  # Lower than of a value set by a user (100), but higher than of mkDefault
  # (1000), which upstream modules use for some of their own values.
  priority = 900;

  isLeaf =
    value:
    !chadLib.core.isAttrs value
    || chadLib.attrsets.isDerivation value
    || value ? _type;

  /**
    Let users override single values of a nested attribute set, without
    the need of using mkForce.

    Lists are left untouched, because the module system concatenates
    them with the ones defined by users. With a lower priority they would
    be discarded instead. For the same reason, do not use it for options
    of the "lines" type. Values with a priority or a condition already
    set are left untouched as well.

    # Example

    ```nix
    mkOverridable {a={b=1;c=[2];};}
    =>
    {a={b=mkOverride 900 1;c=[2];};}
    ```

    # Type

    ```
    mkOverridable :: AttrSet -> AttrSet
    ```

    # Arguments

    config
    : Nested attribute set with option values
  */
  mkOverridable = chadLib.core.mapAttrs (
    _: value:
    if !isLeaf value then
      mkOverridable value
    else if chadLib.core.isList value || value ? _type then
      value
    else
      chadLib.modules.mkOverride priority value
  );
in
{
  inherit mkOverridable;
}
