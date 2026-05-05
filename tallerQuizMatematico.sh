pregunta(){
	#Estructura
	local A=$1
	local B=$2
	local OPERADOR=$3
	local CORRECTA=$4
	local intentos=0

	#While hasta intentos=3
	
	while [ $intentos -lt 3 ]; do
		intentos=$((intentos +1))
		
		read -p "Cuanto es $A $OPERADOR $B ?" respuesta 
		
		#Toca validar si es entoro
		if ! [[ "$respuesta" =~ ^-?[0-9]+$ ]]; then
			echo "Por favor meté un número entero ve"
			intentos=$((intentos-1)) #Para no contar este intento
			continue
		fi
		
		if [ "$respuesta" -eq "$CORRECTA" ]; then 
			echo "respuesta correcta, felicidades manito"
			return 0
		else
			if [ $intentos -lt 3 ]; then
			echo "Nooo mano volvelo hacer, mira bien ve que vas en el intento $intentos/3"
			fi
		fi
	done
	echo "Noo mano paila, te dije que miraras bien mano ya se te agotaron los intentos, la respuesta era $CORRECTA oís"
}

suma(){
 	echo ""
	echo "-----------"
	echo"    ENTRAMOS EN SUMA PAPI   "
	local A=$((RANDOM % 101))
	local B=$((RANDOM % 101))
	local CORRECTA=$((A+B))
	
	pregunta "$A" "$B" "+" "$CORRECTA"
	echo "---------"
	echo ""
}

resta(){
	echo ""
        echo "-----------"
        echo"    ENTRAMOS EN RESTA PAPI"
        local A=$((RANDOM % 101))
        local B=$((RANDOM % 101))
	
	if [$A -lt $B]; then
		local TEMP=$A
		A=$B
		B=$TEMP
	fi

        local CORRECTA=$((A+B)) 

        pregunta "$A" "$B" "-" "$CORRECTA"
        echo "---------"
        echo ""
}

multiplicacion(){

        echo "-----------"
        echo"    ENTRAMOS EN MULTIPLICACION PAPI"
        local A=$((RANDOM % 100 + 1))
        local B=$((RANDOM % 10 + 1 )) #Tocó porque después era muy grande
        local CORRECTA=$((A*B)) 

        pregunta "$A" "$B" "x" "$CORRECTA"
        echo "---------"
}

division(){

        echo "-----------"
        echo"    ENTRAMOS EN DIVISIÓN PAPI"
        local A=$((RANDOM % 10 + 1)) #Hasta 10 no más
        local B=$((RANDOM % 20 + 1))
	
	A=$((A/B)) #Para que no sea inexacta
        local CORRECTA=$((A/B)) 

        pregunta "$A" "$B" "/" "$CORRECTA"
        echo "---------"
} 			

#MENU

while true; do
	echo "---------------------------------------------------------" 
	echo "------ENTRADA AL INFIERNO DE LAS MATEMÁTICAS-------------"
	echo "---------------------------------------------------------"
	echo " 1) SUMA "
	echo " 2) RESTA "
	echo " 3) MULTIPLICACIÓN "
	echo " 4) DIVISIÓN "
	echo " 9) SALIR (COBARDE) "
	echo "---------------------------------------------------------"
	read -p "Elige algo ve: " algo 
	
	case $algo in 
		1) suma	 ;;
                2) resta  ;;
                3) multiplicacion  ;;
                4) division  ;;
		9)
			echo "------------"
			echo "Chao, pa la proxima me traes cholado ois?"
                        echo "------------"
			exit 0
			;;
		*)
                        echo "------------"
			echo "Estás como muy chistosito no? Anda a joder a tu ma"
                        echo "------------"
			;;
	esac
done

