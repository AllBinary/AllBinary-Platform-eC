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
// package org.allbinary.graphics.form.item
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "ABCustomItem"

public class CustomItemUtil : JObject
{
public:
   ABCustomItem * CUSTOM_ITEM_ARRAY;

   void jfields_CustomItemUtil()
   {
    this.CUSTOM_ITEM_ARRAY = ((ABCustomItem *) JR_newArray(sizeof(ABCustomItem), 0));
   }

   CustomItemUtil jinit_CustomItemUtil_0()
   {
      jinit_JObject_0();
      jfields_CustomItemUtil();
      return this;
   }
};

CustomItemUtil CustomItemUtil_instance;

void CustomItemUtil_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   CustomItemUtil_instance = (CustomItemUtil { }).jinit_CustomItemUtil_0();
}

CustomItemUtil CustomItemUtil_getInstance()
{
        return (CustomItemUtil_jclinit(), CustomItemUtil_instance);
}


