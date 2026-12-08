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
import "ScrollCurrentSelectionForm"
import "ABCustomItem"
import "ItemPaintableFactory"
import "BasicColor"
import "FormTypeFactory"
import "Rectangle"

public class PreGameScrollSelectionForm : ScrollCurrentSelectionForm
{
public:
   PreGameScrollSelectionForm jinit_PreGameScrollSelectionForm_5(JString title, ABCustomItem * items, ItemPaintableFactory formPaintableFactory, BasicColor backgroundBasicColor, BasicColor foregroundBasicColor)
   {
      {
        jinit_ScrollCurrentSelectionForm_8(title, (void *)(items), formPaintableFactory, 0, 3, false, backgroundBasicColor, foregroundBasicColor);
      }
      return this;
   }
   virtual void init_1(Rectangle rectangle)
   {
      FormTypeFactory jtemp1;
        jtemp1 = FormTypeFactory_getInstance();
        ScrollCurrentSelectionForm::init(rectangle, jtemp1.TEMP_HORIZONTAL_FORM);
   }
};


void PreGameScrollSelectionForm_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


