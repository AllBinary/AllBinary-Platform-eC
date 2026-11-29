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
// package org.allbinary.game.behavior.topview.placement
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "TiledMap"

public class TileMapPlacementVisitor : JObject
{
public:

   TileMapPlacementVisitor jinit_TileMapPlacementVisitor_0()
   {
      jinit_JObject_0();
      return this;
   }
   virtual void visit(TiledMap lastMap, int * * mapData)
   {
   }
};


void TileMapPlacementVisitor_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


