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
import "ItemPaintableFactory"
import "PreGameLockablePaintable"
import "ScrollCurrentSelectionForm"
import "ItemPaintable"
import "PaintableForm"

public class PreGameLockableFormPaintableFactory : ItemPaintableFactory
{
public:
   int lockedIndex;
   PreGameLockableFormPaintableFactory jinit_PreGameLockableFormPaintableFactory_1(int lockedIndex)
   {
      jinit_ItemPaintableFactory_0();
      {
        this.lockedIndex = lockedIndex;
      }
      return this;
   }
   virtual ItemPaintable getInstanceItemPaintable(PaintableForm paintableForm)
   {
        return (PreGameLockablePaintable { }).jinit_PreGameLockablePaintable_2(((ScrollCurrentSelectionForm)(paintableForm)), this.lockedIndex);
   }
};


void PreGameLockableFormPaintableFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


