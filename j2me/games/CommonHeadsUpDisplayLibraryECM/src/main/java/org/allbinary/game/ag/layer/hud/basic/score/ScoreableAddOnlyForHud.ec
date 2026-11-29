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
import "Scoreable"
import "ScoreHudWidget"

public class ScoreableAddOnlyForHud : Scoreable
{
public:
   ScoreHudWidget scoreHudWidget;
   ScoreableAddOnlyForHud jinit_ScoreableAddOnlyForHud_1(ScoreHudWidget scoreVectorGraphic)
   {
      ScoreHudWidget jtemp1;
      {
        jinit_Scoreable_1(0);
        this.scoreHudWidget = scoreVectorGraphic;
        jtemp1 = this.getScoreHudWidget();
        jtemp1.set_(0);
      }
      return this;
   }
   virtual void removePoints(int points)
   {
   }
   virtual void addPoints(int points)
   {
      ScoreHudWidget jtemp2;
        Scoreable::addPoints(points);
        jtemp2 = this.getScoreHudWidget();
        jtemp2.add(points);
   }
   virtual ScoreHudWidget getScoreHudWidget()
   {
        return this.scoreHudWidget;
   }
};


void ScoreableAddOnlyForHud_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


