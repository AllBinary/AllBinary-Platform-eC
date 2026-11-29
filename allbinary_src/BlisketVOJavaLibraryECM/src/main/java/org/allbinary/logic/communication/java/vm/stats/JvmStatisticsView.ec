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
// package org.allbinary.logic.communication.java.vm.stats
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "JvmStatisticsMapping"
import "DomNodeInterface"
import "HashMap"
import "ModDomHelper"
import "JvmStatisticsData"
import "Node"
import "Document"

public class JvmStatisticsView : JvmStatisticsMapping
{
public:

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "DomNodeInterface") || JvmStatisticsMapping::jimplements(jname);
   }
   JvmStatisticsView jinit_JvmStatisticsView_0()
   {
      {
        jinit_JvmStatisticsMapping_0();
      }
      return this;
   }
   virtual Node toXmlNode(Document document)
   {
        HashMap hashMap;
        Node node;
        hashMap = this.toHashMap();
        node = ModDomHelper_createNameValueNodes_3_DocumentStringHashMap(document, (JvmStatisticsData_jclinit(), JvmStatisticsData_NAME), hashMap);
        return node;
   }
};


void JvmStatisticsView_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


