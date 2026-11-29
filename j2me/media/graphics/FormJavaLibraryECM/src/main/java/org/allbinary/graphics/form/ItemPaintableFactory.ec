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
import "PaintableForm"

public class ItemPaintableFactory : ItemPaintable
{
public:

   ItemPaintableFactory jinit_ItemPaintableFactory_0()
   {
      jinit_ItemPaintable_0();
      return this;
   }
   virtual ItemPaintable getInstanceItemPaintable(PaintableForm paintableForm)
   {
        return (ItemPaintableFactory_jclinit(), ItemPaintableFactory_instance);
   }
};

ItemPaintableFactory ItemPaintableFactory_instance;

void ItemPaintableFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   ItemPaintableFactory_instance = (ItemPaintableFactory { }).jinit_ItemPaintableFactory_0();
}

ItemPaintableFactory ItemPaintableFactory_getInstance()
{
        return (ItemPaintableFactory_jclinit(), ItemPaintableFactory_instance);
}


