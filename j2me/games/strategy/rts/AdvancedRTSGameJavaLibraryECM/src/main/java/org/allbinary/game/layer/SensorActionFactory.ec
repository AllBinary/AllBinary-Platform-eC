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
// package org.allbinary.game.layer
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "SensorAction"

public class SensorActionFactory : JObject
{
public:
   SensorAction ATTACK;
   SensorAction EVADE;

   void jfields_SensorActionFactory()
   {
    this.ATTACK = (SensorAction { }).jinit_SensorAction_1(JR_lit("Attack"));
    this.EVADE = (SensorAction { }).jinit_SensorAction_1(JR_lit("Evade"));
   }
   SensorActionFactory jinit_SensorActionFactory_0()
   {
      jinit_JObject_0();
      jfields_SensorActionFactory();
      {
      }
      return this;
   }
};

SensorActionFactory SensorActionFactory_instance;

void SensorActionFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   SensorActionFactory_instance = (SensorActionFactory { }).jinit_SensorActionFactory_0();
}

SensorActionFactory SensorActionFactory_getInstance()
{
        return (SensorActionFactory_jclinit(), SensorActionFactory_instance);
}


