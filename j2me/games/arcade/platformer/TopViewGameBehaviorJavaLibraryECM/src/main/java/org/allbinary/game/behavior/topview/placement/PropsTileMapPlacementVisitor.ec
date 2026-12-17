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
import "LogUtil"
import "MyRandomFactory"
import "TileLayer"
import "TiledMap"
import "CommonStrings"

public class PropsTileMapPlacementVisitor : TileMapPlacementVisitor
{
public:
   LogUtil logUtil;
   MyRandomFactory randomFactory;

   void jfields_PropsTileMapPlacementVisitor()
   {
    this.logUtil = LogUtil_getInstance();
    this.randomFactory = MyRandomFactory_getInstance();
   }

   PropsTileMapPlacementVisitor jinit_PropsTileMapPlacementVisitor_0()
   {
      jinit_TileMapPlacementVisitor_0();
      jfields_PropsTileMapPlacementVisitor();
      return this;
   }
   virtual void visit(TiledMap lastMap, int * * mapData)
   {
        int layerIndex;
        TileLayer tileLayer;
        int * * mapArray;
        int size;
        int size2;
        layerIndex = 0;
        tileLayer = (((TileLayer)(lastMap.getLayer(layerIndex))));
        mapArray = (void *)(tileLayer.getMapArray());
        size = JR_len(mapData);
        size2 = JR_len(mapData[JR_index((void *)(mapData), 0)]);
        { int index; for (index = 0; index < size; index++) {
            { int index2; for (index2 = 0; index2 < size2; index2++) {
                if (mapArray[JR_index((void *)(mapArray), index)][index2] == 14) {
                } else {
                    this.visit2((void *)(mapArray), (void *)(mapData), index, index2);
                }
                if (index % 7 == 0) {
                    if (mapArray[JR_index((void *)(mapArray), index)][index2] == 19) {
                        int randomInt;
                        randomInt = this.randomFactory.getAbsoluteNextIntAllowZero(3);
                        if (randomInt == 0) {
                            mapData[JR_index((void *)(mapData), index)][index2] = 1;
                        } else if (randomInt == 1) {
                            mapData[JR_index((void *)(mapData), index)][index2] = 81;
                        } else if (randomInt == 2) {
                            mapData[JR_index((void *)(mapData), index)][index2] = 97;
                        }
                    } else if (mapArray[JR_index((void *)(mapArray), index)][index2] == 17) {
                        int randomInt;
                        randomInt = this.randomFactory.getAbsoluteNextIntAllowZero(3);
                        if (randomInt == 0) {
                            mapData[JR_index((void *)(mapData), index)][index2] = 17;
                        } else if (randomInt == 1) {
                            mapData[JR_index((void *)(mapData), index)][index2] = 81;
                        } else if (randomInt == 2) {
                            mapData[JR_index((void *)(mapData), index)][index2] = 97;
                        }
                    }
                }
                if (index2 % 7 == 0) {
                    if (mapArray[JR_index((void *)(mapArray), index)][index2] == 34) {
                        int randomInt;
                        randomInt = this.randomFactory.getAbsoluteNextIntAllowZero(4);
                        if (randomInt == 0) {
                            mapData[JR_index((void *)(mapData), index)][index2] = 33;
                        } else if (randomInt == 1) {
                            mapData[JR_index((void *)(mapData), index)][index2] = 65;
                        } else if (randomInt == 2) {
                            mapData[JR_index((void *)(mapData), index)][index2] = 81;
                        } else if (randomInt == 3) {
                            mapData[JR_index((void *)(mapData), index)][index2] = 97;
                        }
                    }
                }
            } }
        } }
   }
   virtual void visit2(int * * mapArray, int * * mapData, int index, int index2)
   {
        CommonStrings commonStrings;
        int countX;
        int countY;
        int index3;
        commonStrings = CommonStrings_getInstance();
        countX = 0;
        countY = 0;
        index3 = index - 1;
        { int index4; for (index4 = index2 - 1; index4 > 0; index4--) {
            index3--;
            if (index3 < 0 || index4 < 0) {
                return;
            }
            if (mapArray[JR_index((void *)(mapArray), index3)][index4] != 14 || mapData[JR_index((void *)(mapData), index3)][index4] != 0) {
                if (countX > 10 && countY > 10) {
                    int x;
                    int y;
                    { int index5; for (index5 = index3 + 1; index5 < index - 1; index5++) {
                        { int index6; for (index6 = index4 + 1; index6 < index2 - 1; index6++) {
                            if (mapArray[JR_index((void *)(mapArray), index5)][index6] != 14 || mapData[JR_index((void *)(mapData), index5)][index6] != 0) {
                                return;
                            }
                        } }
                    } }
                    x = index - (countX / 2);
                    y = index2 - (countY / 2);
                    if (x >= 0 && y >= 0 && x < JR_len(mapData) && y < JR_len(mapData[JR_index((void *)(mapData), 0)])) {
                    }
                }
                return;
            }
            countY++;
            countX++;
        } }
   }
};


void PropsTileMapPlacementVisitor_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


