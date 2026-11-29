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
// package org.allbinary.graphics.j2me.workarea.tools
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "LogUtil"
import "CommonStrings"
import "GraphicsItemInterfaceFactoryInterface"
import "StatusFactory"
import "GraphicItemFactory"

public class ToolFactory : JObject
{
public:
   LogUtil logUtil;
   CommonStrings commonStrings;
   JObject selectedTool;
   JString tool;
   JString SELECTED_LABEL;

   void jfields_ToolFactory()
   {
    this.logUtil = LogUtil_getInstance();
    this.commonStrings = CommonStrings_getInstance();
    this.selectedTool = null;
    this.tool = null;
    this.SELECTED_LABEL = JR_lit("Selected: ");
   }

   ToolFactory jinit_ToolFactory_0()
   {
      jinit_JObject_0();
      jfields_ToolFactory();
      return this;
   }
   virtual void setSelectedTool(JString tool)
   {
      StatusFactory jtemp1;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            jtemp1 = StatusFactory_getInstance();
            jtemp1.setStatus(JR_concat(JR_ofString(this.SELECTED_LABEL), JR_ofString(tool)));
            this.tool = tool;
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("setSelectionTool"), e);
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
   virtual JObject getSelectedToolFactory()
   {
      StatusFactory jtemp2;
      GraphicItemFactory jtemp3;
        jtemp2 = StatusFactory_getInstance();
        jtemp2.setStatus(JR_concat(JR_ofString(JR_lit("Tool In Use: ")), JR_ofString(this.tool)));
        if (this.tool != null) {
            jtemp3 = GraphicItemFactory_getInstance();
            this.selectedTool = jtemp3.getInstance1(this.tool);
            this.logUtil.putF(JR_concat(JR_ofString(JR_lit("New Tool: ")), JR_ofObject(this.selectedTool)), this, JR_lit("getSelectedToolFactory"));
            return this.selectedTool;
        } else {
            return null;
        }
   }
};

ToolFactory ToolFactory_instance;

void ToolFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   ToolFactory_instance = (ToolFactory { }).jinit_ToolFactory_0();
}

ToolFactory ToolFactory_getInstance()
{
        return (ToolFactory_jclinit(), ToolFactory_instance);
}


