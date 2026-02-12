#!/bin/bash

echo パスワードマネージャーへようこそ！

while true
do
 echo "次の選択肢から入力してください(Add Password/Get Password/Exit):"
 read ch

 case $ch in 

	"Add Password")

               echo サービス名を入力してください：
               read service

               echo ユーザー名を入力してください：
               read user

               echo パスワードを入力してください：
               read password

               echo "${service}:${user}:${password}"  >> pass.txt

               echo パスワードの追記は成功しました。
	       
	       gpg -c pass.txt  #パスフレーズはkohei1215
	       rm pass.txt
	       ;;

	"Get Password")
               echo サービス名を入力してください:
               read service
               
	       gpg -d pass.txt.gpg > pass.txt
	       
	       result=$(grep $service pass.txt)
	       
               if [ -n "$result" ]; then
		  IFS=":" 
		  read service user password <<< "$result"
                  echo サービス名 $service
                  echo ユーザー名 $user
                  echo パスワード $password

	       else
		   echo そのサービス名は保存されていません。
	       fi

	       rm pass.txt
	       ;;
        
        "Exit")
	       echo Thank you!
	       break
	       ;;
	
	*)
	       echo 入力が間違えています。Add Password/Get password/Exitから入力してください。
               ;;

 esac
done

#github flow
