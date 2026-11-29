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
// package org.allbinary.business.time.modified
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "DomNodeInterface"
import "TimeLastModified"
import "DomNodeHelper"
import "Node"
import "ModDomHelper"
import "EntryData"
import "Document"

public class TimeLastModifiedView : JObject
{
public:
   TimeLastModified timeLastModified;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "DomNodeInterface") || JObject::jimplements(jname);
   }
   TimeLastModifiedView jinit_TimeLastModifiedView_1_TimeLastModified(TimeLastModified timeLastModified)
   {
      jinit_JObject_0();
      {
        this.setTimeLastModified(timeLastModified);
      }
      return this;
   }
   TimeLastModifiedView jinit_TimeLastModifiedView_1_Node(Node node)
   {
      jinit_JObject_0();
      {
        this.setTimeLastModified((TimeLastModified { }).jinit_TimeLastModified_1_String(DomNodeHelper_getTextNodeValue_1(node)));
      }
      return this;
   }
   virtual Node toXmlNode(Document document)
   {
      EntryData jtemp1;
      TimeLastModified jtemp2;
        jtemp1 = EntryData_getInstance();
        jtemp2 = this.getTimeLastModified();
        return ModDomHelper_createTextNode(document, jtemp1.TIMECREATED, jtemp2.toString());
   }
   virtual TimeLastModified getTimeLastModified()
   {
        return this.timeLastModified;
   }
   virtual void setTimeLastModified(TimeLastModified timeLastModified)
   {
        this.timeLastModified = timeLastModified;
   }
};


void TimeLastModifiedView_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


