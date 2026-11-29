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
// package admin.tags
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "HelperTag"
import "StringMaker"
import "Tag"

public class ParentInventoryTagHelper : JObject
{
public:

   ParentInventoryTagHelper jinit_ParentInventoryTagHelper_0()
   {
      jinit_JObject_0();
      return this;
   }
   virtual void isValid(JObject tagClass, Tag parentTag)
   {
        if (parentTag == null) {
            JR_throw((Exception { }).jinit_Exception_1(JR_lit("Must have parent tag.")));
        } else if (!(JR_isA(parentTag, class(HelperTag)))) {
            StringMaker stringBuffer;
            stringBuffer = (StringMaker { }).jinit_StringMaker_0();
            stringBuffer.append(JR_lit("Must have at least a "));
            stringBuffer.append(JR_lit("tags.HelperTag"));
            stringBuffer.append(JR_lit(" as parent"));
            stringBuffer.append(JR_lit("and not: "));
            
            stringBuffer.append(JR_getClass(parentTag).getName());
            JR_throw((Exception { }).jinit_Exception_1(stringBuffer.toString()));
        }
   }
};

ParentInventoryTagHelper ParentInventoryTagHelper_instance;

void ParentInventoryTagHelper_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   ParentInventoryTagHelper_instance = (ParentInventoryTagHelper { }).jinit_ParentInventoryTagHelper_0();
}

ParentInventoryTagHelper ParentInventoryTagHelper_getInstance()
{
        return (ParentInventoryTagHelper_jclinit(), ParentInventoryTagHelper_instance);
}


