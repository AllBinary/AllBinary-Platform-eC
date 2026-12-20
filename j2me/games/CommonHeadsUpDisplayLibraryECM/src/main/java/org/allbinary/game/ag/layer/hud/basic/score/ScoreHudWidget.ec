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
// package org.allbinary.game.ag.layer.hud.basic.score
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "NumberStringHud"
import "BasicColorFactory"
import "BasicColor"
import "Font"
import "Graphics"

public class ScoreHudWidget : NumberStringHud
{
public:
   ScoreHudWidget jinit_ScoreHudWidget_5(int maxscore, int location, int direction, int bufferZone, BasicColor basicColor)
   {
      {
        jinit_NumberStringHud_6(JR_lit("Pts "), maxscore, location, direction, bufferZone, basicColor);
        this.updateMaxHeight = 14;
      }
      return this;
   }
   virtual void updateMeasurement(Graphics graphics)
   {
        Font font;
        font = graphics.getFont_0();
        this.updateMaxWidth = font.getSize_0() * 5;
        NumberStringHud::updateMeasurement(graphics);
   }
};


void ScoreHudWidget_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}

ScoreHudWidget ScoreHudWidget_getInstance3(int maxscore, int location, int direction)
{
      BasicColorFactory jtemp1;
        jtemp1 = BasicColorFactory_getInstance();
        return (ScoreHudWidget { }).jinit_ScoreHudWidget_5(maxscore, location, direction, 2, jtemp1.GREY);
}


