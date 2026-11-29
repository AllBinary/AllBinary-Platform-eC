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
// package org.allbinary.graphics.form
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "ItemPaintable"
import "FeaturedAnimationInterfaceFactoryInterfaceFactory"
import "LockedResources"
import "Animation"
import "LockedUtil"
import "Graphics"

public class LockablePaintable : ItemPaintable
{
public:
   Animation animation;
   int lockedIndex;

   void jfields_LockablePaintable()
   {
      FeaturedAnimationInterfaceFactoryInterfaceFactory jtemp2;
      LockedResources jtemp3;
    jtemp3 = LockedResources_getInstance();
    jtemp2 = FeaturedAnimationInterfaceFactoryInterfaceFactory_getInstance();
    
    this.animation = ((Animation)((void * (*)(void *, int))JR_method(jtemp2.get_(jtemp3.LOCKED_DEMO_GAME_FEATURE_RESOURCE), "getInstance1"))(jtemp2.get_(jtemp3.LOCKED_DEMO_GAME_FEATURE_RESOURCE), 0));
   }
   LockablePaintable jinit_LockablePaintable_1(int lockedIndex)
   {
      jinit_ItemPaintable_0();
      jfields_LockablePaintable();
      {
        this.lockedIndex = lockedIndex;
      }
      return this;
   }
   virtual void paint(Graphics graphics, int currentIndex, int x, int y)
   {
      LockedUtil jtemp4;
      Animation jtemp5;
        jtemp4 = LockedUtil_getInstance();
        if (jtemp4.isLocked() && currentIndex >= this.getLockedIndex()) {
            jtemp5 = this.getAnimation();
            jtemp5.paintXY(graphics, x, y);
        }
   }
   virtual int getLockedIndex()
   {
        return this.lockedIndex;
   }
   virtual Animation getAnimation()
   {
        return this.animation;
   }
};


void LockablePaintable_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


