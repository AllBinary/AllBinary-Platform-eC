/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2025 AllBinary 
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
import "Graphics"
import "ABCustomItem"

public class ItemIndexPaintable : JObject
{
public:

   ItemIndexPaintable jinit_ItemIndexPaintable_0()
   {
      jinit_JObject_0();
      return this;
   }
   virtual int paint(Graphics graphics, int index, ABCustomItem item, int dx, int dy)
   {
        return 0;
   }
};

ItemIndexPaintable ItemIndexPaintable_instance;

void ItemIndexPaintable_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   ItemIndexPaintable_instance = (ItemIndexPaintable { }).jinit_ItemIndexPaintable_0();
}

ItemIndexPaintable ItemIndexPaintable_getInstance()
{
        return (ItemIndexPaintable_jclinit(), ItemIndexPaintable_instance);
}


