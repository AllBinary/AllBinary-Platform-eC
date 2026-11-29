/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2022 AllBinary 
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
// package org.allbinary.game.physics.velocity
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "VelocityBehaviorBase"

public class NoDragVelocityBehavior : VelocityBehaviorBase
{
public:

   NoDragVelocityBehavior jinit_NoDragVelocityBehavior_0()
   {
      jinit_VelocityBehaviorBase_0();
      return this;
   }
};

NoDragVelocityBehavior NoDragVelocityBehavior_instance;

void NoDragVelocityBehavior_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   NoDragVelocityBehavior_instance = (NoDragVelocityBehavior { }).jinit_NoDragVelocityBehavior_0();
}


