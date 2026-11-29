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
// package views.generic.basket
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
import "HttpServletRequest"
import "TransformInfoInterface"
import "InventoryEntityFactory"
import "InventoryEntity"
import "BasketInterface"
import "BasketData"
import "Node"
import "HashMap"
import "Set"
import "ItemInterface"
import "BasicItemView"
import "BasicArrayListD"
import "ModDomHelper"
import "Money"
import "SearchData"
import "LogConfigTypes"
import "LogConfigTypeFactory"
import "Document"

public class BasketView : HttpStoreComponentView
{
public:
   LogUtil logUtil;
   HttpServletRequest request;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "DomNodeInterface") || HttpStoreComponentView::jimplements(jname);
   }

   void jfields_BasketView()
   {
    this.logUtil = LogUtil_getInstance();
   }
   BasketView jinit_BasketView_1(JObject transformInfoInterface)
   {
      {
        jinit_HttpStoreComponentView_1(transformInfoInterface);
        jfields_BasketView();
        
        this.request = ((HttpServletRequest)(this.getPageContext().getRequest()));
      }
      return this;
   }
   virtual Node toXmlNode(Document document)
   {
      InventoryEntityFactory jtemp2;
      LogConfigTypeFactory jtemp10;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            InventoryEntity inventoryEntity;
            JObject basketInterface;
            Node basketNode;
            HashMap itemsAndNumberInBasket;
            int numberOfResults;
            JObject items;
            JObject * productArray;
            int size;
            Node totalNumberNode;
            Node totalNumberTextNode;
            Node totalWeightNode;
            Node totalWeightTextNode;
            Node subTotalNode;
            Node subTotalTextNode;
            jtemp2 = InventoryEntityFactory_getInstance();
            inventoryEntity = jtemp2.getInventoryEntityInstance();
            
            
            basketInterface = this.getWeblisketSession().getOrder().getBasket();
            basketNode = document.createElement((BasketData_jclinit(), BasketData_BASKET));
            itemsAndNumberInBasket = ((HashMap)((void * (*)(void *))JR_method(basketInterface, "getItems"))(basketInterface));
            numberOfResults = 1;
            items = itemsAndNumberInBasket.keySet();
            productArray = ((void (*)(void *))JR_method(items, "toArray"))(items);
            size = JR_len(productArray);
            { int index; for (index = 0; index < size; index++) {
                JString product;
                JObject itemInterface;
                product = JString_copy(((JString)(productArray[index])));
                itemInterface = inventoryEntity.getItem(product);
                if (itemInterface != null) {
                    BasicItemView basicItemView;
                    Node node;
                    JString numberInBasket;
                    Money itemPrice;
                    Money itemTotal;
                    basicItemView = (BasicItemView { }).jinit_BasicItemView_2(itemInterface, (BasicArrayListD { }).jinit_BasicArrayListD_0());
                    node = basicItemView.toXmlNode(document);
                    
                    numberInBasket = ((Integer)((void * (*)(void *, void *))JR_method(basketInterface, "getNumberOf"))(basketInterface, product)).toString();
                    node.appendChild(ModDomHelper_createNameValueNodes_3_DocumentStringString(document, (BasketData_jclinit(), BasketData_ITEMTOTALINBASKET), numberInBasket));
                    itemPrice = ((Money)((void * (*)(void *))JR_method(itemInterface, "getPrice"))(itemInterface));
                    itemTotal = (Money { }).jinit_Money_1_Money(itemPrice);
                    
                    itemTotal.multiply_1_int(((Integer)((void * (*)(void *, void *))JR_method(basketInterface, "getNumberOf"))(basketInterface, product)).intValue());
                    node.appendChild(ModDomHelper_createNameValueNodes_3_DocumentStringString(document, (BasketData_jclinit(), BasketData_ITEMTOTAL), itemTotal.toString()));
                    basketNode.appendChild(node);
                } else {
                    this.logUtil.putF(JR_concat(JR_ofString(JR_lit("Product Failed: ")), JR_ofString(product)), this, JR_lit("toXmlNode"));
                }
                numberOfResults++;
            } }
            totalNumberNode = document.createElement((SearchData_jclinit(), SearchData_TOTAL_NUMBER_ITEMS));
            
            totalNumberTextNode = document.createTextNode(((Integer)((void * (*)(void *))JR_method(basketInterface, "getNumberOfItems"))(basketInterface)).toString());
            totalNumberNode.appendChild(totalNumberTextNode);
            totalWeightNode = document.createElement((BasketData_jclinit(), BasketData_TOTALWEIGHT));
            
            totalWeightTextNode = document.createTextNode(((JString)((void * (*)(void *))JR_method(basketInterface, "getTotalWeight"))(basketInterface)).toString());
            totalWeightNode.appendChild(totalWeightTextNode);
            subTotalNode = document.createElement((BasketData_jclinit(), BasketData_SUBTOTAL));
            
            subTotalTextNode = document.createTextNode(((Money)((void * (*)(void *))JR_method(basketInterface, "getSubTotal"))(basketInterface)).toString());
            subTotalNode.appendChild(subTotalTextNode);
            basketNode.appendChild(totalNumberNode);
            basketNode.appendChild(totalWeightNode);
            basketNode.appendChild(subTotalNode);
            { Node jreturnValue = basketNode; JR_pop(&jtry1); return jreturnValue; }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            jtemp10 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp10.XSLLOGGINGERROR)) {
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
      LogConfigTypeFactory jtemp11;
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
            jtemp11 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp11.TAGHELPERERROR)) {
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


void BasketView_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


