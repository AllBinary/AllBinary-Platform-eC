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
// package org.allbinary.game.score
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "HighScoresHelperBase"
import "CircularIndexUtil"
import "NullHighScoresSingletonFactory"
import "HighScores"

public class HighScoresHelper2 : HighScoresHelperBase
{
public:
   CircularIndexUtil circularIndexUtil;
   HighScores selectedHighScores;

   void jfields_HighScoresHelper2()
   {
    this.circularIndexUtil = CircularIndexUtil_createInstanceAt(0, 0);
    this.selectedHighScores = NullHighScoresSingletonFactory_getInstance();
   }

   HighScoresHelper2 jinit_HighScoresHelper2_0()
   {
      jinit_HighScoresHelperBase_0();
      jfields_HighScoresHelper2();
      return this;
   }
   virtual void setSelectedHighScores(HighScores selectedHighScores)
   {
        this.selectedHighScores = selectedHighScores;
   }
   virtual HighScores getSelectedHighScores()
   {
        return this.selectedHighScores;
   }
   virtual void setHighScoresArray(HighScores * highScoresArrayP)
   {
        HighScoresHelperBase::setHighScoresArray((void *)(highScoresArrayP));
        this.circularIndexUtil.setSize(JR_len(this.highScoresArrayP));
        this.selectHighScores();
   }
   virtual void selectHighScores()
   {
        HighScores highScores;
        int index;
        if (JR_len(this.highScoresArrayP) == 0) {
            this.setSelectedHighScores(NullHighScoresSingletonFactory_getInstance());
            return;
        }
        this.circularIndexUtil.next();
        highScores = this.highScoresArrayP[JR_index((void *)(this.highScoresArrayP), this.circularIndexUtil.getIndex())];
        index = 0;
        while (highScores.getTotal() < 1 && index < JR_len(this.highScoresArrayP)) {
            highScores = this.highScoresArrayP[JR_index((void *)(this.highScoresArrayP), this.circularIndexUtil.next())];
            index++;
        }
        this.setSelectedHighScores(highScores);
   }
};


void HighScoresHelper2_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


