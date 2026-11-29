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
// package org.allbinary.game.layer
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "DisplayInfoSingleton"
import "ViewPositionBase"
import "AllBinaryLayer"

public class GameLayerUtil : JObject
{
public:
   GameLayerUtil jinit_GameLayerUtil_0()
   {
      jinit_JObject_0();
      {
      }
      return this;
   }
};


void GameLayerUtil_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}

bool GameLayerUtil_isOnScreen(AllBinaryLayer layer)
{
        DisplayInfoSingleton displayInfo;
        ViewPositionBase viewPosition;
        displayInfo = DisplayInfoSingleton_getInstance();
        viewPosition = layer.getViewPosition();
        return GameLayerUtil_isInside(viewPosition.getX(), viewPosition.getY(), viewPosition.getX2(), viewPosition.getY2(), 0, 0, displayInfo.getLastWidth(), displayInfo.getLastHeight());
}

bool GameLayerUtil_isInside(int rectX1, int rectY1, int rectX2, int rectY2, int rect2X1, int rect2Y1, int rect2X2, int rect2Y2)
{
        if (rectX1 > rect2X1 && rectX2 < rect2X2 && rectY1 > rect2Y1 && rectY2 < rect2Y2) {
            return true;
        } else {
            return false;
        }
}


