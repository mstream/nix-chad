# Items with the same label replace the default ones
{ keys, newTabArguments }:
let
  newTabItem = {
    ${keys.menuItem "New tab"} = {
      ${keys.newTab} = newTabArguments;
    };
  };
in
{
  bar = newTabItem;
  tab = newTabItem;
}
