install : 	
	#install commands
	python -m pip install --upgrade pip &&\
				pip install -r requirements.txt

format :
	#format commands
	black .

test :
	#test

deploy :
	#deploy

all : install test deploy