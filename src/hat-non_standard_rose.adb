--  Rose version.
--
--  Rose has no shell, so there is no command string to run: Sys always
--  fails, without calling C's `system`.  The directory separator is '/'.
--  Rose has no environment variables either (Rose's ADR 0037), so its
--  run-time system has no Ada.Environment_Variables: Get_Env finds no
--  variable, and Set_Env raises Program_Error, as Ada.Environment_Variables
--  does where the environment doesn't support them (RM A.17).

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

  function Get_Env (Name : String) return String is
    pragma Unreferenced (Name);
  begin
    return "";
  end Get_Env;

  procedure Set_Env (Name : String; Value : String) is
    pragma Unreferenced (Name, Value);
  begin
    raise Program_Error with "Rose has no environment variables";
  end Set_Env;

end Non_Standard;
