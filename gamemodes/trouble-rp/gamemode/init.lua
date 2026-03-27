--- Adição de arquivos `.lua` para o cliente.

AddCSLuaFile( "cl_init.lua" );
AddCSLuaFile( "shared.lua" );

--- Inclusão do arquivo `shared.lua` para o servidor.

include( "shared.lua" );

--- Chamada de sobreposição de métodos.

function GM:PlayerSpawn( __PlayerEntity )
	
	local __PlayerModels__ =
	{
		"models/player/Group01/male_0" .. math.random( 1 , 9 ) .. ".mdl",
		"models/player/Group01/female_0" .. math.random( 1 , 6 ) .. ".mdl",
	};
	
	__PlayerEntity:SetModel(  __PlayerModels__[math.random( #__PlayerModels__ )] );
	__PlayerEntity:SetNW2Bool( "NW2__IsLeftEyeDamaged" , false );
	__PlayerEntity:SetNW2Bool( "NW2__IsRightEyeDamaged" , false );
	__PlayerEntity:SetupHands(  );
end
