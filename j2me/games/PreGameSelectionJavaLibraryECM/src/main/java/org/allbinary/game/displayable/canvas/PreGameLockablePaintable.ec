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
// package org.allbinary.game.displayable.canvas
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "LockablePaintable"
import "ScrollCurrentSelectionForm"
import "GameFeatureImageCacheFactory"
import "LockedResources"
import "LockedUtil"
import "Graphics"

public class PreGameLockablePaintable : LockablePaintable
{
public:
   int halfWidth;
   ScrollCurrentSelectionForm paintableForm;
   PreGameLockablePaintable jinit_PreGameLockablePaintable_2(ScrollCurrentSelectionForm paintableForm, int lockedIndex)
   {
      Image jtemp1;
      ImageCache jtemp2;
      LockedResources jtemp3;
      {
        jinit_LockablePaintable_1(lockedIndex);
        this.paintableForm = paintableForm;
        jtemp3 = LockedResources_getInstance();
        jtemp2 = GameFeatureImageCacheFactory_getInstance();
        jtemp1 = jtemp2.getWithKey(jtemp3.LOCKED_DEMO_GAME_FEATURE_RESOURCE);
        this.halfWidth = jtemp1.getWidth_0() / 2;
      }
      return this;
   }
   virtual void paint(Graphics graphics, int currentIndex, int x, int y)
   {
      LockedUtil jtemp4;
      ScrollCurrentSelectionForm jtemp5;
      Animation jtemp6;
      ScrollCurrentSelectionForm jtemp7;
      ScrollCurrentSelectionForm jtemp8;
        jtemp5 = this.getPaintableForm();
        jtemp4 = LockedUtil_getInstance();
        if (jtemp4.isLocked() && jtemp5.getSelectedIndex() >= this.getLockedIndex()) {
            jtemp7 = this.getPaintableForm();
            jtemp8 = this.getPaintableForm();
            jtemp6 = this.getAnimation();
            jtemp6.paintXY(graphics, jtemp7.getDx() - this.halfWidth, jtemp8.getDy() + 34);
        }
   }
   virtual ScrollCurrentSelectionForm getPaintableForm()
   {
        return this.paintableForm;
   }
};


void PreGameLockablePaintable_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


