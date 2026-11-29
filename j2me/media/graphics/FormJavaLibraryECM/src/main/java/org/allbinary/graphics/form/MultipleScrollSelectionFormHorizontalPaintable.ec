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
import "ItemIndexPaintable"
import "MultipleScrollSelectionHorizontalForm"
import "Graphics"
import "ABCustomItem"

public class MultipleScrollSelectionFormHorizontalPaintable : ItemIndexPaintable
{
public:
   MultipleScrollSelectionHorizontalForm multipleScrollSelectionForm;
   MultipleScrollSelectionFormHorizontalPaintable jinit_MultipleScrollSelectionFormHorizontalPaintable_1(MultipleScrollSelectionHorizontalForm multipleScrollSelectionForm)
   {
      jinit_ItemIndexPaintable_0();
      {
        this.multipleScrollSelectionForm = multipleScrollSelectionForm;
      }
      return this;
   }
   virtual int paint(Graphics graphics, int index, ABCustomItem item, int dx, int dy)
   {
        return this.multipleScrollSelectionForm.paintHorizontal(graphics, index, item, dx, dy);
   }
};


void MultipleScrollSelectionFormHorizontalPaintable_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


