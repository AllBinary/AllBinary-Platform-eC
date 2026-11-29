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
// package org.allbinary.business.time.created
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "DomNodeInterface"
import "TimeCreated"
import "DomNodeHelper"
import "Node"
import "ModDomHelper"
import "EntryData"
import "Document"

public class TimeCreatedView : JObject
{
public:
   TimeCreated timeCreated;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "DomNodeInterface") || JObject::jimplements(jname);
   }
   TimeCreatedView jinit_TimeCreatedView_1_TimeCreated(TimeCreated timeCreated)
   {
      jinit_JObject_0();
      {
        this.setTimeCreated(timeCreated);
      }
      return this;
   }
   TimeCreatedView jinit_TimeCreatedView_1_Node(Node node)
   {
      jinit_JObject_0();
      {
        this.setTimeCreated((TimeCreated { }).jinit_TimeCreated_1_String(DomNodeHelper_getTextNodeValue_1(node)));
      }
      return this;
   }
   virtual Node toXmlNode(Document document)
   {
      EntryData jtemp1;
      TimeCreated jtemp2;
        jtemp1 = EntryData_getInstance();
        jtemp2 = this.getTimeCreated();
        return ModDomHelper_createTextNode(document, jtemp1.TIMECREATED, jtemp2.toString());
   }
   virtual TimeCreated getTimeCreated()
   {
        return this.timeCreated;
   }
   virtual void setTimeCreated(TimeCreated timeCreated)
   {
        this.timeCreated = timeCreated;
   }
};


void TimeCreatedView_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


