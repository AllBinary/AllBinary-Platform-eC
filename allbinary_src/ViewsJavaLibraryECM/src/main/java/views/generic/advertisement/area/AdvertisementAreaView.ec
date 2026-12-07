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
// package views.generic.advertisement.area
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
import "AdvertisementAreaData"
import "TransformInfoInterface"
import "AdvertisementAreasEntityFactory"
import "AdvertisementAreasEntityInterface"
import "AdvertisementAreaInterface"
import "LogConfigTypes"
import "LogConfigTypeFactory"
import "Node"
import "Document"

public class AdvertisementAreaView : HttpStoreComponentView
{
public:
   LogUtil logUtil;
   JString advertisementAreaName;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "DomNodeInterface") || HttpStoreComponentView::jimplements(jname);
   }

   void jfields_AdvertisementAreaView()
   {
    this.logUtil = LogUtil_getInstance();
   }
   AdvertisementAreaView jinit_AdvertisementAreaView_1(JObject transformInfoInterface)
   {
      HashMap jtemp1;
      AdvertisementAreaData jtemp2;
      {
        jinit_HttpStoreComponentView_1(transformInfoInterface);
        jfields_AdvertisementAreaView();
        jtemp2 = AdvertisementAreaData_getInstance();
        jtemp1 = this.getPropertiesHashMap();
        this.advertisementAreaName = ((JString)(jtemp1.get_(jtemp2.NAME)));
      }
      return this;
   }
   virtual Node toXmlNode(Document document)
   {
      JObject jtemp3;
      LogConfigTypeFactory jtemp4;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            JObject advertisementAreasEntityInterface;
            JObject advertisementAreaInterface;
            advertisementAreasEntityInterface = AdvertisementAreasEntityFactory_getInstance();
            jtemp3 = this.getTransformInfoInterface();
            advertisementAreaInterface = ((JObject)((void * (*)(void *, void *, void *))JR_method(advertisementAreasEntityInterface, "get__2"))(advertisementAreasEntityInterface, ((JString)((void * (*)(void *))JR_method(jtemp3, "getStoreName"))(jtemp3)), this.advertisementAreaName));
            { Node jreturnValue = null; JR_pop(&jtry1); return jreturnValue; }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            jtemp4 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp4.XSLLOGGINGERROR)) {
                this.logUtil.put(this.commonStrings.FAILURE, this, JR_lit("toXmlNode"), e);
            }
            JR_throw(e);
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
      LogConfigTypeFactory jtemp5;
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
            jtemp5 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp5.TAGHELPERERROR)) {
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


void AdvertisementAreaView_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


