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
// package org.allbinary.game.view
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "ViewPositionFactoryInterface"
import "StaticTileLayerIntoPositionViewPosition"
import "ViewPositionBase"

public class StaticTileLayerViewPositionFactory : JObject
{
public:

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "ViewPositionFactoryInterface") || JObject::jimplements(jname);
   }

   StaticTileLayerViewPositionFactory jinit_StaticTileLayerViewPositionFactory_0()
   {
      jinit_JObject_0();
      return this;
   }
   virtual ViewPositionBase getInstance()
   {
        return (StaticTileLayerIntoPositionViewPosition { }).jinit_StaticTileLayerIntoPositionViewPosition_0();
   }
};


void StaticTileLayerViewPositionFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


