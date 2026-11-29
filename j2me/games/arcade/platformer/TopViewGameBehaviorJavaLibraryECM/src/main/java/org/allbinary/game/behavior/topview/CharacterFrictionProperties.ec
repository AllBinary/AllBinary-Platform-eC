/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2006 AllBinary 
 *  
 * By agreeing to this license you and any business entity you represent are 
 * legally bound to the AllBinary Open License Version 1 legal agreement. 
 *  
 * You may obtain the AllBinary Open License Version 1 legal agreement from 
 * AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
 *  
 * Created By: Travis Berthelot 
 *   
 */
// Generated Code Do Not Modify
// package org.allbinary.game.behavior.topview
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "FrictionProperties"
import "FrictionData"

public class CharacterFrictionProperties : FrictionProperties
{
public:
   int WATER_FRICTION_NOMINATOR;
   int AIR_FRICTION_NOMINATOR;
   int COLLISION_FRICTION_NOMINATOR;
   CharacterFrictionProperties jinit_CharacterFrictionProperties_3(int airFriction, int waterFriction, int collisionFriction)
   {
      jinit_FrictionProperties_0();
      {
        this.AIR_FRICTION_NOMINATOR = FrictionData_getFrictionDenominator() - airFriction;
        this.COLLISION_FRICTION_NOMINATOR = FrictionData_getFrictionDenominator() - collisionFriction;
        this.WATER_FRICTION_NOMINATOR = FrictionData_getFrictionDenominator() - waterFriction;
      }
      return this;
   }
   virtual int getWATER_FRICTION_NOMINATOR()
   {
        return this.WATER_FRICTION_NOMINATOR;
   }
   virtual int getAIR_FRICTION_NOMINATOR()
   {
        return this.AIR_FRICTION_NOMINATOR;
   }
   virtual int getCOLLISION_FRICTION_NOMINATOR()
   {
        return this.COLLISION_FRICTION_NOMINATOR;
   }
};


void CharacterFrictionProperties_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


