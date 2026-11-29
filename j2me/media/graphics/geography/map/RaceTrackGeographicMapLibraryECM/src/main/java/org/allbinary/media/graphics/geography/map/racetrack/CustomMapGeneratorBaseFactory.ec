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
// package org.allbinary.media.graphics.geography.map.racetrack
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "CustomMapGeneratorBase"
import "RaceTrackGeographicMap"

public class CustomMapGeneratorBaseFactory : JObject
{
public:
   CustomMapGeneratorBaseFactory jinit_CustomMapGeneratorBaseFactory_0()
   {
      jinit_JObject_0();
      {
      }
      return this;
   }
   virtual CustomMapGeneratorBase create(RaceTrackGeographicMap raceTrackGeographicMap)
   {
        return (CustomMapGeneratorBase { }).jinit_CustomMapGeneratorBase_0();
   }
};

CustomMapGeneratorBaseFactory CustomMapGeneratorBaseFactory_instance;

void CustomMapGeneratorBaseFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   CustomMapGeneratorBaseFactory_instance = (CustomMapGeneratorBaseFactory { }).jinit_CustomMapGeneratorBaseFactory_0();
}

CustomMapGeneratorBaseFactory CustomMapGeneratorBaseFactory_getInstance()
{
        return (CustomMapGeneratorBaseFactory_jclinit(), CustomMapGeneratorBaseFactory_instance);
}


