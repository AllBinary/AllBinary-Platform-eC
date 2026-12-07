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
// package org.allbinary.logic.communication.http.request.session
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "WeblisketSessionInterface"
import "HttpSession"
import "HttpServletRequest"
import "HashMap"
import "PageContext"
import "StoreFrontData"
import "UserData"
import "PaymentGatewayData"
import "WeblisketSessionData"
import "BooleanFactory"
import "UserRoleData"
import "UserRole"
import "GLOBALS2"
import "UserRoleB"
import "StoreFrontFactory"
import "StoreFrontInterface"
import "StringValidationUtil"
import "OrderInterface"
import "Order"
import "Basket"

public class WeblisketSession : JObject
{
public:
   HttpSession session;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "WeblisketSessionInterface") || JObject::jimplements(jname);
   }
   WeblisketSession jinit_WeblisketSession_2_HashMapPageContext(HashMap hashMap, PageContext pageContext)
   {
      {
        jinit_WeblisketSession_2_HashMapHttpServletRequest(hashMap, ((HttpServletRequest)(pageContext.getRequest())));
      }
      return this;
   }
   WeblisketSession jinit_WeblisketSession_2_HashMapHttpServletRequest(HashMap hashMap, HttpServletRequest httpServletRequest)
   {
      StoreFrontData jtemp1;
      jinit_JObject_0();
      {
        HashMap propertiesHashMap;
        HttpServletRequest request;
        propertiesHashMap = hashMap;
        request = httpServletRequest;
        this.session = request.getSession(true);
        if (this.getStoreName() == null) {
            jtemp1 = StoreFrontData_getInstance();
            this.setStoreName(((JString)(propertiesHashMap.get_(jtemp1.NAME))));
        }
      }
      return this;
   }
   virtual JString getId()
   {
        return this.session.getId();
   }
   virtual void setPassword(JString password)
   {
        this.session.setAttribute((UserData_jclinit(), UserData_PASSWORD), password);
   }
   virtual void setUserName(JString userName)
   {
        this.session.setAttribute((UserData_jclinit(), UserData_USERNAME), userName);
   }
   virtual void setPaymentMethod(JString value)
   {
        this.session.setAttribute((PaymentGatewayData_jclinit(), PaymentGatewayData_NAME).toString(), value);
   }
   virtual void setAuthenticated_0()
   {
      BooleanFactory jtemp2;
        jtemp2 = BooleanFactory_getInstance();
        this.session.setAttribute((WeblisketSessionData_jclinit(), WeblisketSessionData_AUTHENTICATED), jtemp2.TRUE_STRING);
   }
   virtual void setRole(UserRole aRole)
   {
        this.session.setAttribute((UserRoleData_jclinit(), UserRoleData_NAME).toString(), aRole);
   }
   virtual void setAttempts(Integer value)
   {
        this.session.setAttribute((WeblisketSessionData_jclinit(), WeblisketSessionData_ATTEMPTS), value);
   }
   virtual void setTimeout(JString value)
   {
        this.session.setAttribute((WeblisketSessionData_jclinit(), WeblisketSessionData_TIMEOUT), value);
   }
   virtual void setStoreName(JString value)
   {
      StoreFrontData jtemp3;
        jtemp3 = StoreFrontData_getInstance();
        this.session.setAttribute(jtemp3.NAME, value);
   }
   virtual JString getWebAppPath()
   {
        return ((JString)(this.session.getAttribute((GLOBALS2_jclinit(), GLOBALS2_WEBAPPPATH))));
   }
   virtual JString getUserName()
   {
        return ((JString)(this.session.getAttribute((UserData_jclinit(), UserData_USERNAME))));
   }
   virtual JString getPassword()
   {
        return ((JString)(this.session.getAttribute((UserData_jclinit(), UserData_PASSWORD))));
   }
   virtual JString getPaymentMethod()
   {
        return ((JString)(this.session.getAttribute((PaymentGatewayData_jclinit(), PaymentGatewayData_NAME).toString())));
   }
   virtual JString getAuthentication()
   {
        return ((JString)(this.session.getAttribute((WeblisketSessionData_jclinit(), WeblisketSessionData_AUTHENTICATED))));
   }
   virtual Integer getAttempts()
   {
        return ((Integer)(this.session.getAttribute((WeblisketSessionData_jclinit(), WeblisketSessionData_ATTEMPTS))));
   }
   virtual JString getTimeout()
   {
        return ((JString)(this.session.getAttribute((WeblisketSessionData_jclinit(), WeblisketSessionData_TIMEOUT))));
   }
   virtual JString getStoreName()
   {
      StoreFrontData jtemp4;
        jtemp4 = StoreFrontData_getInstance();
        return ((JString)(this.session.getAttribute(jtemp4.NAME)));
   }
   virtual UserRole getRole()
   {
      BasicUserRole jtemp5;
        UserRole userRole;
        userRole = ((UserRole)(this.session.getAttribute((UserRoleData_jclinit(), UserRoleData_NAME).toString())));
        if (userRole != null) {
            jtemp5 = userRole.getBasicUserRole();
            return UserRoleB_getRole(jtemp5.getRole());
        } else {
            return null;
        }
   }
   virtual JObject getOrder()
   {
      StringValidationUtil jtemp6;
        JObject storeFrontInterface;
        JString basketName;
        storeFrontInterface = StoreFrontFactory_getInstance1(this.getStoreName());
        basketName = ((JString)((void * (*)(void *))JR_method(storeFrontInterface, "getBasketName"))(storeFrontInterface));
        jtemp6 = StringValidationUtil_getInstance();
        if (!jtemp6.isEmpty(basketName)) {
            JObject orderInterface;
            orderInterface = ((JObject)(this.session.getAttribute(basketName)));
            if (orderInterface == null) {
                orderInterface = ((JObject)((Order { }).jinit_Order_1((Basket { }).jinit_Basket_0())));
            }
            this.session.setAttribute(basketName, orderInterface);
            return orderInterface;
        } else {
            JR_throw((Exception { }).jinit_Exception_1(JR_lit("Basket Name Not Found")));
        }
   }
   virtual void setAuthenticated_1(bool value)
   {
      BooleanFactory jtemp7;
        jtemp7 = BooleanFactory_getInstance();
        this.session.setAttribute((WeblisketSessionData_jclinit(), WeblisketSessionData_AUTHENTICATED), jtemp7.FALSE_STRING);
   }
   virtual void clear()
   {
        this.session.removeAttribute((WeblisketSessionData_jclinit(), WeblisketSessionData_AUTHENTICATED));
        this.session.removeAttribute((WeblisketSessionData_jclinit(), WeblisketSessionData_TIMEOUT));
        this.session.removeAttribute((UserRoleData_jclinit(), UserRoleData_NAME).toString());
        this.session.removeAttribute((UserData_jclinit(), UserData_USERNAME));
   }
   virtual int64 getCreationTime()
   {
        return this.session.getCreationTime();
   }
   virtual int64 getLastAccessedTime()
   {
        return this.session.getLastAccessedTime();
   }
   virtual void removeBasket()
   {
      StringValidationUtil jtemp8;
        JObject storeFrontInterface;
        JString basketName;
        storeFrontInterface = StoreFrontFactory_getInstance1(this.getStoreName());
        basketName = ((JString)((void * (*)(void *))JR_method(storeFrontInterface, "getBasketName"))(storeFrontInterface));
        jtemp8 = StringValidationUtil_getInstance();
        if (!jtemp8.isEmpty(basketName)) {
            this.session.removeAttribute(basketName);
        }
   }
};


void WeblisketSession_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


