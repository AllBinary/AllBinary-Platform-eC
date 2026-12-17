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
import "TileMapPlacementVisitor"
import "TiledMap"

public class AllAnimationsEverywhereTileMapPlacementVisitor : TileMapPlacementVisitor
{
public:

   AllAnimationsEverywhereTileMapPlacementVisitor jinit_AllAnimationsEverywhereTileMapPlacementVisitor_0()
   {
      jinit_TileMapPlacementVisitor_0();
      return this;
   }
   virtual void visit(TiledMap lastMap, int * * mapData)
   {
        int size;
        int size2;
        size = JR_len(mapData);
        size2 = JR_len(mapData[JR_index((void *)(mapData), 0)]) - 7;
        { int index; for (index = 0; index < size; index++) {
            { int index2; for (index2 = 0; index2 < size2; index2 += 7) {
                mapData[JR_index((void *)(mapData), index)][index2] = 1;
                mapData[JR_index((void *)(mapData), index)][index2 + 1] = 17;
                mapData[JR_index((void *)(mapData), index)][index2 + 2] = 33;
                mapData[JR_index((void *)(mapData), index)][index2 + 3] = 49;
                mapData[JR_index((void *)(mapData), index)][index2 + 4] = 65;
                mapData[JR_index((void *)(mapData), index)][index2 + 5] = 81;
                mapData[JR_index((void *)(mapData), index)][index2 + 6] = 97;
            } }
        } }
   }
};


void AllAnimationsEverywhereTileMapPlacementVisitor_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


