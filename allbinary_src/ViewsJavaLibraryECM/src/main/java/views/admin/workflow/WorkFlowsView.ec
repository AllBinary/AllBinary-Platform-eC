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
// package views.admin.workflow
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "HttpStoreComponentView"
import "DomNodeInterface"
import "LogUtil"
import "BasicArrayList"
import "WorkFlowEntityFactory"
import "TransformInfoInterface"
import "LicensingException"
import "LogConfigTypes"
import "LogConfigTypeFactory"
import "WorkFlowData"
import "Node"
import "WorkFlowInterface"
import "Document"

public class WorkFlowsView : HttpStoreComponentView
{
public:
   LogUtil logUtil;
   BasicArrayList workFlowsVector;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "DomNodeInterface") || HttpStoreComponentView::jimplements(jname);
   }

   void jfields_WorkFlowsView()
   {
    this.logUtil = LogUtil_getInstance();
   }
   WorkFlowsView jinit_WorkFlowsView_1(JObject transformInfoInterface)
   {
      WorkFlowEntity jtemp1;
      WorkFlowEntityFactory jtemp2;
      WeblisketSession jtemp3;
      {
        jinit_HttpStoreComponentView_1(transformInfoInterface);
        jfields_WorkFlowsView();
        jtemp3 = this.getWeblisketSession();
        jtemp2 = WorkFlowEntityFactory_getInstance();
        jtemp1 = jtemp2.create2();
        this.workFlowsVector = jtemp1.get__1(jtemp3.getStoreName());
      }
      return this;
   }
   virtual void addDomNodeInterfaces()
   {
        this.addDomNodeInterface(((JObject)(this)));
   }
   virtual JString view()
   {
      LogConfigTypeFactory jtemp4;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            this.addDomNodeInterfaces();
            { JString jreturnValue = HttpStoreComponentView::view(); JR_pop(&jtry1); return jreturnValue; }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            jtemp4 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp4.TAGHELPERERROR)) {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("view()"), e);
            }
            JR_throw(e);
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
   virtual Node toXmlNode(Document document)
   {
      WorkFlowData jtemp5;
      LogConfigTypeFactory jtemp6;
        {
            JR_Frame jtry2;
            Throwable jrethrow2 = null;
            JR_push(&jtry2);
            if (setjmp(jtry2.buf) == 0) {
            Node node;
            int size;
            jtemp5 = WorkFlowData_getInstance();
            node = document.createElement(jtemp5.WORKFLOWS);
            size = this.workFlowsVector.size();
            { int index; for (index = 0; index < size; index++) {
                JObject workFlowInterface;
                workFlowInterface = ((JObject)(this.workFlowsVector.get_(index)));
            } }
            { Node jreturnValue = node; JR_pop(&jtry2); return jreturnValue; }
            JR_pop(&jtry2);
            } else {
            Throwable jcaught2 = jtry2.exception;
            if (JR_isA(jcaught2, class(Exception))) {
            Exception e = (Exception)jcaught2;
            jtemp6 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp6.VIEWERROR)) {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("toXmlNode()"), e);
            }
            return null;
            }
            else jrethrow2 = jcaught2;
            }
            if (jrethrow2 != null) JR_throw(jrethrow2);
        }
   }
};


void WorkFlowsView_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


