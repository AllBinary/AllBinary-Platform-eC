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
import "ItemIndexDx"
import "ScrollCurrentSelectionForm"
import "ABCustomItem"

public class TempHorizontalItemIndexDx : ItemIndexDx
{
public:
   ScrollCurrentSelectionForm scrollCurrentSelectionForm;
   TempHorizontalItemIndexDx jinit_TempHorizontalItemIndexDx_1(ScrollCurrentSelectionForm scrollCurrentSelectionForm)
   {
      jinit_ItemIndexDx_0();
      {
        this.scrollCurrentSelectionForm = scrollCurrentSelectionForm;
      }
      return this;
   }
   virtual int getDx(int index, ABCustomItem item, int dx, int dy)
   {
        return this.scrollCurrentSelectionForm.getXTempHorizontalForm(index, item, dx, dy);
   }
};


void TempHorizontalItemIndexDx_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


