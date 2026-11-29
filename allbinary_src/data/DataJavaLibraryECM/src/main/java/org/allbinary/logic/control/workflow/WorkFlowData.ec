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
// package org.allbinary.logic.control.workflow
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"

public class WorkFlowData : JObject
{
public:
   JString WORKFLOWS;
   JString WORKFLOW;
   JString NAME;
   JString DATA;

   void jfields_WorkFlowData()
   {
    this.WORKFLOWS = JR_lit("WORKFLOWS");
    this.WORKFLOW = JR_lit("WORKFLOW");
    this.NAME = JR_lit("WORKFLOW_NAME");
    this.DATA = JR_lit("WORKFLOW_DATA");
   }
   WorkFlowData jinit_WorkFlowData_0()
   {
      jinit_JObject_0();
      jfields_WorkFlowData();
      {
      }
      return this;
   }
};

WorkFlowData WorkFlowData_instance;

void WorkFlowData_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   WorkFlowData_instance = (WorkFlowData { }).jinit_WorkFlowData_0();
}

WorkFlowData WorkFlowData_getInstance()
{
        return (WorkFlowData_jclinit(), WorkFlowData_instance);
}


