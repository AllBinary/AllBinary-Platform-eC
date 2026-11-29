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
// package org.allbinary.view
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "DisplayInfoSingleton"
import "StaticViewPosition"
import "ViewPositionBase"

public class CenterStaticViewPositionFactory : JObject
{
public:
   CenterStaticViewPositionFactory jinit_CenterStaticViewPositionFactory_0()
   {
      jinit_JObject_0();
      {
      }
      return this;
   }
   virtual ViewPositionBase getInstance1(int z)
   {
        DisplayInfoSingleton displayInfoSingleton;
        displayInfoSingleton = DisplayInfoSingleton_getInstance();
        return (StaticViewPosition { }).jinit_StaticViewPosition_3((displayInfoSingleton.getLastWidth() >> 1), (displayInfoSingleton.getLastHeight() >> 1), z);
   }
};


void CenterStaticViewPositionFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


