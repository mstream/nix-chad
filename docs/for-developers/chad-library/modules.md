# module system helpers {#sec-functions-library-modules}


## `lib.modules.mkOverridable` {#function-library-lib.modules.mkOverridable}

Let users override single values of a nested attribute set, without
the need of using mkForce.

Lists are left untouched, because the module system concatenates
them with the ones defined by users. With a lower priority they would
be discarded instead. For the same reason, do not use it for options
of the "lines" type. Values with a priority or a condition already
set are left untouched as well.

### Example

```nix
mkOverridable {a={b=1;c=[2];};}
=>
{a={b=mkOverride 900 1;c=[2];};}
```

### Type

```
mkOverridable :: AttrSet -> AttrSet
```

### Arguments

config
: Nested attribute set with option values


