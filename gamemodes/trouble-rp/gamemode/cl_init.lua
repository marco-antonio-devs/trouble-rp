--- Inclusão do arquivo `shared.lua` para o cliente.

include( "shared.lua" );

--- Chamada de funções locais.

local function CalculateView( __Target )
	
	local __View__ = __Target:GetAttachment( __Target:LookupAttachment( "eyes" ) );
	
	if not ( __View__ ) then
		
		return ( nil );
	end
	
	local __Velocity__ = __Target:GetVelocity(  );
	local __Speed2D__ = __Velocity__:Length2D(  );
	
	local __SmoothedPosition__ = __View__.Pos;
	
	if ( __Speed2D__ > 50 ) then
		
		__View__.Pos.x = __View__.Pos.x;
		__SmoothedPosition__ = LerpVector( 0.9 , __SmoothedPosition__ , __View__.Pos );
		
		local __SubtleHeadBob__ = math.sin( CurTime(  ) * __Speed2D__ / 45 ) * 0.65;
		
		__SmoothedPosition__.z = __SmoothedPosition__.z + __SubtleHeadBob__;
	end
	
	local __PlayerView__ =
	{
		origin     = __SmoothedPosition__,
		angles     = __View__.Ang,
		znear      = 1,
		drawviewer = true
	};
	
	return ( __PlayerView__ );
end

--- Chamada de gatilhos.

hook.Add( "CalcView" , "FirstPersonDeath" , function( __PlayerEntity , __Position , __Angles , __FieldOfView )
	
	if ( __PlayerEntity:Alive(  ) ) then
		
		return ( CalculateView( __PlayerEntity ) );
	else
		
		local __Ragdoll__ = __PlayerEntity:GetRagdollEntity(  );
		local __Specification__ = __PlayerEntity:GetObserverTarget(  );
		
		if ( IsValid( __Ragdoll__ ) ) and ( ( __Ragdoll__ == __Specification__ ) or not ( IsValid( __Specification__ ) ) ) then
			
			return ( CalculateView( __Ragdoll__ ) );
		end
		
		if ( IsValid( __Specification__ ) ) and ( __Specification__:GetClass(  ) == "prop_ragdoll" ) then
			
			return ( CalculateView( __Specification__ ) );
		end
	end
end );
