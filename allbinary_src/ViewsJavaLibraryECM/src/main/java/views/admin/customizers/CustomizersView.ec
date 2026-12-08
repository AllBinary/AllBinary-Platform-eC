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
// package views.admin.customizers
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
import "CommonStrings"
import "BasicArrayList"
import "TransformInfoEntityBuilder"
import "TransformInfoInterface"
import "TransformTemplateCustomizersData"
import "Node"
import "BasicArrayListD"
import "CustomizerTransformInfoData"
import "GLOBALS2"
import "BodyData"
import "TitleData"
import "Arrays"
import "StringComparator"
import "ModDomHelper"
import "TransformTemplateCustomizerData"
import "TransformTemplateCustomizerUtil"
import "LogConfigTypes"
import "LogConfigTypeFactory"
import "Document"

public class CustomizersView : HttpStoreComponentView
{
public:
   LogUtil logUtil;
   CommonStrings commonStrings;
   BasicArrayList customizersVector;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "DomNodeInterface") || HttpStoreComponentView::jimplements(jname);
   }

   void jfields_CustomizersView()
   {
    this.logUtil = LogUtil_getInstance();
    this.commonStrings = CommonStrings_getInstance();
   }
   CustomizersView jinit_CustomizersView_1(JObject transformInfoInterface)
   {
      TransformInfoEntity jtemp1;
      WeblisketSession jtemp2;
      {
        jinit_HttpStoreComponentView_1(transformInfoInterface);
        jfields_CustomizersView();
        jtemp2 = this.getWeblisketSession();
        jtemp1 = TransformInfoEntityBuilder_getInstance();
        this.customizersVector = jtemp1.getNames(jtemp2.getStoreName());
      }
      return this;
   }
   virtual Node toXmlNode(Document document)
   {
      BodyData jtemp3;
      TitleData jtemp4;
      TransformTemplateCustomizerUtil jtemp5;
      WeblisketSession jtemp6;
      LogConfigTypeFactory jtemp7;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            Node node;
            BasicArrayList unsortedCustomizerViewVector;
            int size;
            JObject * objectArray;
            node = document.createElement((TransformTemplateCustomizersData_jclinit(), TransformTemplateCustomizersData_NAME));
            unsortedCustomizerViewVector = (BasicArrayListD { }).jinit_BasicArrayListD_0();
            size = this.customizersVector.size();
            { int index; for (index = 0; index < size; index++) {
                JString viewName;
                viewName = ((JString)(this.customizersVector.get_(index)));
                jtemp3 = BodyData_getInstance();
                jtemp4 = TitleData_getInstance();
                if (viewName.indexOf_1((CustomizerTransformInfoData_jclinit(), CustomizerTransformInfoData_NAME)) > 0 && viewName.indexOf_1((GLOBALS2_jclinit(), GLOBALS2_EDIT)) > 0 && viewName.indexOf_1(jtemp3.VIEWNAMEKEY) > 0 && viewName.indexOf_1(jtemp4.VIEWNAMEKEY) > 0) {
                    unsortedCustomizerViewVector.add(viewName);
                }
            } }
            objectArray = ((JObject *)(unsortedCustomizerViewVector.toArray()));
            Arrays_sort((void *)(objectArray), (StringComparator { }).jinit_StringComparator_0());
            { int index; for (index = 0; index < JR_len(objectArray); index++) {
                JString viewName;
                Node viewNameNode;
                viewName = ((JString)(objectArray[index]));
                jtemp6 = this.getWeblisketSession();
                jtemp5 = TransformTemplateCustomizerUtil_getInstance();
                viewNameNode = ModDomHelper_createNameValueNodes_4_DocumentStringStringString(document, (TransformTemplateCustomizerData_jclinit(), TransformTemplateCustomizerData_NAME), viewName, jtemp5.getPageNameHack(viewName, jtemp6.getStoreName()));
                node.appendChild(viewNameNode);
            } }
            { Node jreturnValue = node; JR_pop(&jtry1); return jreturnValue; }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            jtemp7 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp7.XSLLOGGINGERROR)) {
                this.logUtil.put(this.commonStrings.FAILURE, this, JR_lit("toXmlNode"), e);
            }
            return null;
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
   virtual void addDomNodeInterfaces()
   {
        this.addDomNodeInterface(((JObject)(this)));
   }
   virtual JString view()
   {
      LogConfigTypeFactory jtemp8;
        {
            JR_Frame jtry2;
            Throwable jrethrow2 = null;
            JR_push(&jtry2);
            if (setjmp(jtry2.buf) == 0) {
            this.addDomNodeInterfaces();
            { JString jreturnValue = HttpStoreComponentView::view(); JR_pop(&jtry2); return jreturnValue; }
            JR_pop(&jtry2);
            } else {
            Throwable jcaught2 = jtry2.exception;
            if (JR_isA(jcaught2, class(Exception))) {
            Exception e = (Exception)jcaught2;
            jtemp8 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp8.TAGHELPERERROR)) {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("view()"), e);
            }
            JR_throw(e);
            }
            else jrethrow2 = jcaught2;
            }
            if (jrethrow2 != null) JR_throw(jrethrow2);
        }
   }
};


void CustomizersView_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


