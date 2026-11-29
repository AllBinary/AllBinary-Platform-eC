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
// package org.allbinary.canvas
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "PointFactory"
import "GPoint"

public class GameGlobalsFactory : JObject
{
public:
   bool newCanvas;
   int64 newDisplaybleTime;
   GPoint point;

   void jfields_GameGlobalsFactory()
   {
      PointFactory jtemp1;
    this.newCanvas = true;
    this.newDisplaybleTime = ((int64) (Integer_jclinit(), Integer_MIN_VALUE));
    jtemp1 = PointFactory_getInstance();
    this.point = jtemp1.ZERO_ZERO;
   }

   GameGlobalsFactory jinit_GameGlobalsFactory_0()
   {
      jinit_JObject_0();
      jfields_GameGlobalsFactory();
      return this;
   }
};

GameGlobalsFactory GameGlobalsFactory_instance;

void GameGlobalsFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   GameGlobalsFactory_instance = (GameGlobalsFactory { }).jinit_GameGlobalsFactory_0();
}

GameGlobalsFactory GameGlobalsFactory_getInstance()
{
        return (GameGlobalsFactory_jclinit(), GameGlobalsFactory_instance);
}


