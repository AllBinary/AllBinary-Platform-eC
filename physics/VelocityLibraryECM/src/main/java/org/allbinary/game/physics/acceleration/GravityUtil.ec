/*
 *
 * AllBinary Open License Version 1
 * Copyright (c) 2011 AllBinary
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
// package org.allbinary.game.physics.acceleration
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "BasicVelocityProperties"

public class GravityUtil : JObject
{
public:
   int GAME_GRAVITY_VELOCITY;
   int MAX_GAME_VELOCITY;

   void jfields_GravityUtil()
   {
    this.GAME_GRAVITY_VELOCITY = 1800;
    this.MAX_GAME_VELOCITY = 18000;
   }

   GravityUtil jinit_GravityUtil_0()
   {
      jinit_JObject_0();
      jfields_GravityUtil();
      return this;
   }
   virtual void process(BasicVelocityProperties velocityProperties, int customGravity)
   {
      BasicDecimal jtemp1;
        jtemp1 = velocityProperties.getVelocityYBasicDecimalP();
        jtemp1.addint(customGravity);
   }
};

GravityUtil GravityUtil_instance;

void GravityUtil_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   GravityUtil_instance = (GravityUtil { }).jinit_GravityUtil_0();
}

GravityUtil GravityUtil_getInstance()
{
        return (GravityUtil_jclinit(), GravityUtil_instance);
}


