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
// package views.generic.inventory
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
import "TransformInfoInterface"
import "LogConfigTypes"
import "LogConfigTypeFactory"
import "InventoryEntityFactory"
import "InventoryEntity"
import "InventoryData"
import "Node"
import "StoreFrontFactory"
import "BasicArrayList"
import "ModDomHelper"
import "SearchData"
import "ItemInterface"
import "BasicItemView"
import "BasicArrayListD"
import "Document"

public class InventoryView : HttpStoreComponentView
{
public:
   LogUtil logUtil;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "DomNodeInterface") || HttpStoreComponentView::jimplements(jname);
   }

   void jfields_InventoryView()
   {
    this.logUtil = LogUtil_getInstance();
   }
   InventoryView jinit_InventoryView_1(JObject transformInfoInterface)
   {
      {
        jinit_HttpStoreComponentView_1(transformInfoInterface);
        jfields_InventoryView();
      }
      return this;
   }
   virtual Node toXmlNode(Document document)
   {
      LogConfigTypeFactory jtemp1;
      InventoryEntityFactory jtemp2;
      JObject jtemp3;
      Integer jtemp4;
      BasicItemView jtemp5;
      LogConfigTypeFactory jtemp6;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            InventoryEntity inventoryEntityInterface;
            Node inventoryNode;
            BasicArrayList itemVector;
            int size;
            jtemp1 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp1.VIEW)) {
                this.logUtil.putF(JR_lit("Starting"), this, JR_lit("toXmlNode"));
            }
            jtemp2 = InventoryEntityFactory_getInstance();
            inventoryEntityInterface = jtemp2.getInventoryEntityInstance();
            inventoryNode = document.createElement((InventoryData_jclinit(), InventoryData_INVENTORY));
            jtemp3 = this.getTransformInfoInterface();
            itemVector = inventoryEntityInterface.getItems(StoreFrontFactory_getInstance1(((JString)((void * (*)(void *))JR_method(jtemp3, "getStoreName"))(jtemp3))));
            jtemp4 = (Integer { }).jinit_Integer_1(itemVector.size());
            inventoryNode.appendChild(ModDomHelper_createNameValueNodes_3_DocumentStringString(document, (SearchData_jclinit(), SearchData_TOTAL_NUMBER_ITEMS_ON_THIS_PAGE), jtemp4.toString()));
            size = itemVector.size();
            { int index; for (index = 0; index < size; index++) {
                JObject itemInterface;
                itemInterface = ((JObject)(itemVector.get_(index)));
                if (itemInterface != null) {
                    Node node;
                    jtemp5 = (BasicItemView { }).jinit_BasicItemView_2(itemInterface, (BasicArrayListD { }).jinit_BasicArrayListD_0());
                    node = jtemp5.toXmlNode(document);
                    inventoryNode.appendChild(node);
                } else {
                    this.logUtil.putF(JR_lit("Inventory"), this, JR_lit("toXmlNode"));
                }
            } }
            { Node jreturnValue = inventoryNode; JR_pop(&jtry1); return jreturnValue; }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            jtemp6 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp6.VIEWERROR)) {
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
      LogConfigTypeFactory jtemp7;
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
            JString error;
            error = JR_lit("Failed to view Inventory");
            jtemp7 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp7.TAGHELPERERROR)) {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("view()"), e);
            }
            return error;
            }
            else jrethrow2 = jcaught2;
            }
            if (jrethrow2 != null) JR_throw(jrethrow2);
        }
   }
};


void InventoryView_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


