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
import "HighScores"

public class HighScoresHelper : HighScoresHelperBase
{
public:
   CircularIndexUtil circularIndexUtil;
   int lastIndex;

   void jfields_HighScoresHelper()
   {
    this.circularIndexUtil = CircularIndexUtil_createInstanceAt(0, 0);
    this.lastIndex = -1;
   }

   HighScoresHelper jinit_HighScoresHelper_0()
   {
      jinit_HighScoresHelperBase_0();
      jfields_HighScoresHelper();
      return this;
   }
   virtual void setHighScoresArray(HighScores * highScoresArrayP)
   {
        HighScoresHelperBase::setHighScoresArray((void *)(highScoresArrayP));
        this.circularIndexUtil.setSize(JR_len(this.highScoresArrayP));
   }
   virtual HighScores getNextHighScores()
   {
        HighScores highScores;
        int index;
        highScores = this.highScoresArrayP[JR_index((void *)(this.highScoresArrayP), this.circularIndexUtil.getIndex())];
        index = 0;
        while ((highScores.getTotal() < 1 || this.lastIndex == this.circularIndexUtil.getIndex()) && index < JR_len(this.highScoresArrayP)) {
            this.circularIndexUtil.next();
            highScores = this.highScoresArrayP[JR_index((void *)(this.highScoresArrayP), this.circularIndexUtil.getIndex())];
            index++;
        }
        this.lastIndex = this.circularIndexUtil.getIndex();
        return highScores;
   }
   virtual bool isAnyHighScores()
   {
        bool anyScores;
        HighScores highScores;
        if (JR_len(this.highScoresArrayP) < 1) {
            return false;
        }
        anyScores = false;
        highScores = null;
        { int index; for (index = JR_len(this.highScoresArrayP) - 1; index >= 0; index--) {
            highScores = this.highScoresArrayP[JR_index((void *)(this.highScoresArrayP), index)];
            if (highScores.getTotal() > 0) {
                anyScores = 1;
            }
        } }
        return anyScores;
   }
};


void HighScoresHelper_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


