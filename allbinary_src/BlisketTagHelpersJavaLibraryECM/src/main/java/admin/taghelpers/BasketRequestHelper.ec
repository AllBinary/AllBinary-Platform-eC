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
// package admin.taghelpers
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "TagHelper"
import "LogUtil"
import "BasicItemData"
import "WeblisketSession"
import "StoreFrontInterface"
import "HashMap"
import "PageContext"
import "HttpServletRequest"
import "StoreFrontData"
import "StoreFront"
import "StoreFrontFactory"
import "BasketData"
import "BasketInterface"
import "InventoryEntityFactory"
import "LogConfigTypes"
import "LogConfigTypeFactory"

public class BasketRequestHelper : TagHelper
{
public:
   LogUtil logUtil;
   BasicItemData basicItemData;
   WeblisketSession weblisketSession;
   JObject storeFrontInterface;
   HashMap propertiesHashMap;
   PageContext pageContext;
   HttpServletRequest request;
   JString id;
   JString num;
   int MAX;

   void jfields_BasketRequestHelper()
   {
    this.logUtil = LogUtil_getInstance();
    this.basicItemData = BasicItemData_getInstance();
    this.MAX = 200;
   }
   BasketRequestHelper jinit_BasketRequestHelper_2(HashMap propertiesHashMap, PageContext pageContext)
   {
      StoreFrontData jtemp1;
      jinit_TagHelper_0();
      jfields_BasketRequestHelper();
      {
        JString storeName;
        this.propertiesHashMap = propertiesHashMap;
        this.pageContext = pageContext;
        this.request = ((HttpServletRequest)(pageContext.getRequest()));
        jtemp1 = StoreFrontData_getInstance();
        storeName = ((JString)(propertiesHashMap.get_(jtemp1.NAME)));
        if (storeName != null) {
            this.storeFrontInterface = StoreFrontFactory_getInstance1(storeName);
        } else {
            this.storeFrontInterface = (StoreFront { }).jinit_StoreFront_0();
        }
        this.weblisketSession = (WeblisketSession { }).jinit_WeblisketSession_2_HashMapPageContext(propertiesHashMap, pageContext);
        this.getFormData();
      }
      return this;
   }
   void getFormData()
   {
        this.id = this.request.getParameter(this.basicItemData.ID);
        this.num = this.request.getParameter((BasketData_jclinit(), BasketData_ITEMTOTALINBASKET));
   }
   virtual Boolean addItemToBasket()
   {
      JObject jtemp2;
      InventoryEntity jtemp3;
      InventoryEntityFactory jtemp4;
      LogConfigTypeFactory jtemp5;
      LogConfigTypeFactory jtemp6;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            if (this.id != null && this.num != null) {
                JObject basket;
                jtemp2 = this.weblisketSession.getOrder();
                basket = ((JObject)((void * (*)(void *))JR_method(jtemp2, "getBasket"))(jtemp2));
                jtemp4 = InventoryEntityFactory_getInstance();
                jtemp3 = jtemp4.getInventoryEntityInstance();
                if (jtemp3.getItem(this.id) == null) {
                    { Boolean jreturnValue = false; JR_pop(&jtry1); return jreturnValue; }
                }
                ((void (*)(void *, void *, void *))JR_method(basket, "addItem"))(basket, this.id, this.num);
            }
            jtemp5 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp5.SQLTAGS)) {
                this.logUtil.putF(JR_lit("Successfully added item to Basket"), this, JR_lit("addItemToBasket()"));
            }
            { Boolean jreturnValue = true; JR_pop(&jtry1); return jreturnValue; }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            jtemp6 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp6.SQLTAGSERROR)) {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("addItemToBasket()"), e);
            }
            return false;
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
   virtual Boolean removeItemFromBasket()
   {
      JObject jtemp7;
      LogConfigTypeFactory jtemp8;
      LogConfigTypeFactory jtemp9;
        {
            JR_Frame jtry2;
            Throwable jrethrow2 = null;
            JR_push(&jtry2);
            if (setjmp(jtry2.buf) == 0) {
            if (this.id != null) {
                JObject basket;
                jtemp7 = this.weblisketSession.getOrder();
                basket = ((JObject)((void * (*)(void *))JR_method(jtemp7, "getBasket"))(jtemp7));
                ((void (*)(void *, void *))JR_method(basket, "removeItem"))(basket, this.id);
            }
            jtemp8 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp8.SQLTAGS)) {
                this.logUtil.putF(JR_lit("Successfully removed item from Basket"), this, JR_lit("removeItemFromBasket()"));
            }
            { Boolean jreturnValue = true; JR_pop(&jtry2); return jreturnValue; }
            JR_pop(&jtry2);
            } else {
            Throwable jcaught2 = jtry2.exception;
            if (JR_isA(jcaught2, class(Exception))) {
            Exception e = (Exception)jcaught2;
            jtemp9 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp9.SQLTAGSERROR)) {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("removeItemFromBasket()"), e);
            }
            return false;
            }
            else jrethrow2 = jcaught2;
            }
            if (jrethrow2 != null) JR_throw(jrethrow2);
        }
   }
   virtual Boolean adjustBasket()
   {
      JObject jtemp10;
      LogConfigTypeFactory jtemp11;
      LogConfigTypeFactory jtemp12;
        {
            JR_Frame jtry3;
            Throwable jrethrow3 = null;
            JR_push(&jtry3);
            if (setjmp(jtry3.buf) == 0) {
            JObject basket;
            jtemp10 = this.weblisketSession.getOrder();
            basket = ((JObject)((void * (*)(void *))JR_method(jtemp10, "getBasket"))(jtemp10));
            if (this.id != null && this.num != null) {
                ((void (*)(void *, void *, void *))JR_method(basket, "adjustItem"))(basket, this.id, this.num);
            }
            jtemp11 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp11.SQLTAGS)) {
                this.logUtil.putF(JR_lit("Successfull Adjusted Basket"), this, JR_lit("adjustBasket()"));
            }
            { Boolean jreturnValue = true; JR_pop(&jtry3); return jreturnValue; }
            JR_pop(&jtry3);
            } else {
            Throwable jcaught3 = jtry3.exception;
            if (JR_isA(jcaught3, class(Exception))) {
            Exception e = (Exception)jcaught3;
            jtemp12 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp12.SQLTAGSERROR)) {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("adjustBasket()"), e);
            }
            return false;
            }
            else jrethrow3 = jcaught3;
            }
            if (jrethrow3 != null) JR_throw(jrethrow3);
        }
   }
};


void BasketRequestHelper_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


