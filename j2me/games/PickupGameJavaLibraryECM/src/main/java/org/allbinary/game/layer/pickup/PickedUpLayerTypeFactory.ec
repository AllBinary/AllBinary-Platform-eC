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
// package org.allbinary.game.layer.pickup
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "PickedUpLayerType"
import "StringUtil"

public class PickedUpLayerTypeFactory : JObject
{
public:
   PickedUpLayerType NONE;
   PickedUpLayerType BEAM;
   PickedUpLayerType MINE;
   PickedUpLayerType PROJECTILE;
   PickedUpLayerType ENHANCEMENT;
   PickedUpLayerType MORPH;
   PickedUpLayerType PART;
   PickedUpLayerType HEAL;
   PickedUpLayerType LIFE;
   PickedUpLayerType POINTS;

   void jfields_PickedUpLayerTypeFactory()
   {
      StringUtil jtemp1;
    jtemp1 = StringUtil_getInstance();
    this.NONE = (PickedUpLayerType { }).jinit_PickedUpLayerType_1(jtemp1.NULL_STRING);
    this.BEAM = (PickedUpLayerType { }).jinit_PickedUpLayerType_1(JR_lit("BEAM"));
    this.MINE = (PickedUpLayerType { }).jinit_PickedUpLayerType_1(JR_lit("MINE"));
    this.PROJECTILE = (PickedUpLayerType { }).jinit_PickedUpLayerType_1(JR_lit("PROJECTILE"));
    this.ENHANCEMENT = (PickedUpLayerType { }).jinit_PickedUpLayerType_1(JR_lit("Enhancement"));
    this.MORPH = (PickedUpLayerType { }).jinit_PickedUpLayerType_1(JR_lit("Morph"));
    this.PART = (PickedUpLayerType { }).jinit_PickedUpLayerType_1(JR_lit("Part"));
    this.HEAL = (PickedUpLayerType { }).jinit_PickedUpLayerType_1(JR_lit("Heal"));
    this.LIFE = (PickedUpLayerType { }).jinit_PickedUpLayerType_1(JR_lit("Life"));
    this.POINTS = (PickedUpLayerType { }).jinit_PickedUpLayerType_1(JR_lit("Points"));
   }

   PickedUpLayerTypeFactory jinit_PickedUpLayerTypeFactory_0()
   {
      jinit_JObject_0();
      jfields_PickedUpLayerTypeFactory();
      return this;
   }
};

PickedUpLayerTypeFactory PickedUpLayerTypeFactory_instance;

void PickedUpLayerTypeFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   PickedUpLayerTypeFactory_instance = (PickedUpLayerTypeFactory { }).jinit_PickedUpLayerTypeFactory_0();
}

PickedUpLayerTypeFactory PickedUpLayerTypeFactory_getInstance()
{
        return (PickedUpLayerTypeFactory_jclinit(), PickedUpLayerTypeFactory_instance);
}


