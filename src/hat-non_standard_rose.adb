--  Rose version.
--
--  Rose has no shell, so there is no command string to run: Sys always
--  fails, without calling C's `system`.  The directory separator is '/'.

separate (HAT) package body Non_Standard is

  procedure Sys (Command : String; Result : out Integer) is
    pragma Unreferenced (Command);
  begin
    Result := -1;  --  As `system` does when no command could be run.
  end Sys;

  function Directory_Separator return Character is
  begin
    return '/';
  end Directory_Separator;

end Non_Standard;
