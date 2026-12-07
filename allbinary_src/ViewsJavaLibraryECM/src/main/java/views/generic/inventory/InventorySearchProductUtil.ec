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
import "LogUtil"
import "CommonStrings"
import "InventoryEntityFactory"
import "InventoryEntity"
import "ItemInterface"
import "TransformStoreDocumentFactory"
import "TransformDocumentInterface"
import "BasicItemView"
import "BasicArrayListD"
import "XmlDocumentHelper"
import "StoreTransformer"
import "TransformInfoHttpSearch"
import "TransformInfoInterface"
import "LogConfigTypes"
import "LogConfigTypeFactory"
import "AbeClientInformationInterface"
import "SearchRequest"

public class InventorySearchProductUtil : JObject
{
public:
   LogUtil logUtil;
   CommonStrings commonStrings;
   JString ITEM_NOT_FOUND;

   void jfields_InventorySearchProductUtil()
   {
    this.logUtil = LogUtil_getInstance();
    this.commonStrings = CommonStrings_getInstance();
    this.ITEM_NOT_FOUND = JR_lit("Item Not Found.");
   }

   InventorySearchProductUtil jinit_InventorySearchProductUtil_0()
   {
      jinit_JObject_0();
      jfields_InventorySearchProductUtil();
      return this;
   }
   virtual JString getProduct(JObject abeClientInformation, SearchRequest searchRequest, JString product)
   {
      InventoryEntityFactory jtemp1;
      Node jtemp2;
      BasicItemView jtemp3;
      StoreTransformer jtemp4;
      LogConfigTypeFactory jtemp5;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            InventoryEntity inventoryEntityInterface;
            JObject itemInterface;
            jtemp1 = InventoryEntityFactory_getInstance();
            inventoryEntityInterface = jtemp1.getInventoryEntityInstance();
            itemInterface = inventoryEntityInterface.getItem(product);
            if (itemInterface != null) {
                JObject viewDocumentInterface;
                JString success;
                JString outputStr;
                viewDocumentInterface = TransformStoreDocumentFactory_getInstance1(searchRequest);
                jtemp3 = (BasicItemView { }).jinit_BasicItemView_2(itemInterface, (BasicArrayListD { }).jinit_BasicArrayListD_0());
                jtemp2 = ((Node)((void * (*)(void *))JR_method(viewDocumentInterface, "getBaseNode"))(viewDocumentInterface));
                jtemp2.appendChild(jtemp3.toXmlNode(((Document)((void * (*)(void *))JR_method(viewDocumentInterface, "getDoc"))(viewDocumentInterface))));
                success = XmlDocumentHelper_toString1(((Document)((void * (*)(void *))JR_method(viewDocumentInterface, "getDoc"))(viewDocumentInterface)));
                jtemp4 = (StoreTransformer { }).jinit_StoreTransformer_2(abeClientInformation, ((JObject)((TransformInfoHttpSearch { }).jinit_TransformInfoHttpSearch_1(searchRequest))));
                outputStr = jtemp4.translate(success);
                { JString jreturnValue = outputStr; JR_pop(&jtry1); return jreturnValue; }
            } else {
                { JString jreturnValue = this.ITEM_NOT_FOUND; JR_pop(&jtry1); return jreturnValue; }
            }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            jtemp5 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp5.PRODUCTSEARCHLOGGINGERROR)) {
                this.logUtil.put(this.commonStrings.FAILURE, this, JR_lit("getProduct"), e);
            }
            JR_throw((Exception { }).jinit_Exception_1(JR_lit("Failed to getProduct")));
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
};

InventorySearchProductUtil InventorySearchProductUtil_instance;

void InventorySearchProductUtil_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   InventorySearchProductUtil_instance = (InventorySearchProductUtil { }).jinit_InventorySearchProductUtil_0();
}

InventorySearchProductUtil InventorySearchProductUtil_getInstance()
{
        return (InventorySearchProductUtil_jclinit(), InventorySearchProductUtil_instance);
}


