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
// package org.allbinary.business.user.commerce.inventory.item.option
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"

public class XmlOptionItemData : JObject
{
public:

   XmlOptionItemData jinit_XmlOptionItemData_0()
   {
      jinit_JObject_0();
      return this;
   }
};

JString XmlOptionItemData_XML_FILE_STATUS;
JString XmlOptionItemData_OPTION_XML_FILE;

void XmlOptionItemData_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   XmlOptionItemData_XML_FILE_STATUS = JR_lit("XMLOPTIONITEM_XML_FILE_STATUS");
   
   XmlOptionItemData_OPTION_XML_FILE = JR_lit("XMLOPTIONITEM_OPTION_XML_FILE");
}


